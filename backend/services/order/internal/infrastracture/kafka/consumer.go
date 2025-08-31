package kafka

import (
	"context"
	"encoding/json"
	"log"
	"order_service/internal/application/service"
	"order_service/internal/domain/model"

	"github.com/segmentio/kafka-go"
)

type Consumer struct {
	reader       *kafka.Reader
	orderService service.OrderService
}

func NewConsumer(brokers []string, topic, groupID string, orderService service.OrderService) *Consumer {
	reader := kafka.NewReader(kafka.ReaderConfig{
		Brokers: brokers,
		GroupID: groupID,
		Topic:   topic,
	})
	return &Consumer{
		reader:       reader,
		orderService: orderService,
	}
}

func (c *Consumer) Start(ctx context.Context) {
	for {
		m, err := c.reader.ReadMessage(ctx)
		if err != nil {
			log.Printf("kafka: error reading message: %v", err)
			continue
		}

		var order model.Order
		if err := json.Unmarshal(m.Value, &order); err != nil {
			log.Printf("kafka: invalid json: %v", err)
			continue
		}

		if err := c.orderService.CreateOrder(ctx, order); err != nil {
			log.Printf("kafka: failed to save order %s: %v", order.OrderUID, err)
			continue
		}

		log.Printf("kafka: order %s saved successfully", order.OrderUID)
	}
}
