package main

import (
	"context"
	"log"
	"order_service/internal/application/service"
	"order_service/internal/infrastracture/cache"
	"order_service/internal/infrastracture/kafka"
	"order_service/internal/infrastracture/persistance"
	"order_service/internal/interface/http"
	"os"
	"os/signal"
	"syscall"
)

func main() {
	dbHost := os.Getenv("DB_HOST")
	dbUser := os.Getenv("DB_USER")
	dbPass := os.Getenv("DB_PASS")
	dbName := os.Getenv("DB_NAME")
	dbPort := os.Getenv("DB_PORT")

	ctx := context.Background()

	storage, err := persistance.NewPostgresStorage(ctx, dbHost, dbUser, dbName, dbPass, dbPort)
	if err != nil {
		log.Fatalf("Failed to connect to Postgres: %v", err)
	}

	orderRepository := persistance.NewOrderRepository(storage.DB())
	orderCache := cache.NewOrderCache()
	err = orderCache.LoadFromDB(ctx, orderRepository)
	if err != nil {
		log.Fatalf("Failed to load orders from cache: %v", err)
	}

	orderService := service.NewOrderService(orderRepository, orderCache)

	brokers := []string{"localhost:9092"}
	topic := "orders"
	groupID := "orders_consumer_group"
	consumer := kafka.NewConsumer(brokers, topic, groupID, orderService)

	go consumer.Start(ctx)

	router := http.NewRouter(orderService)

	sigs := make(chan os.Signal, 1)
	signal.Notify(sigs, syscall.SIGINT, syscall.SIGTERM)

	go func() {
		if err := router.Run(":8080"); err != nil {
			log.Fatalf("Failed to run Gin server: %v", err)
		}
	}()

	<-sigs
	log.Println("Shutting down...")
	storage.Close()
}
