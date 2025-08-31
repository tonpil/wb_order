package cache

import (
	"context"
	"log"
	"order_service/internal/domain/model"
	"order_service/internal/domain/repository"
	"sync"
)

type OrderCache interface {
	Get(orderUID string) (*model.Order, bool)
	Set(order *model.Order)
	LoadFromDB(ctx context.Context, repo repository.OrderRepository) error
}

type orderCache struct {
	mu    sync.RWMutex
	cache map[string]*model.Order
}

func NewOrderCache() *orderCache {
	return &orderCache{
		cache: make(map[string]*model.Order),
	}
}

func (c *orderCache) Get(orderUID string) (*model.Order, bool) {
	c.mu.RLock()
	defer c.mu.RUnlock()
	order, ok := c.cache[orderUID]
	return order, ok
}

func (c *orderCache) Set(order *model.Order) {
	c.mu.Lock()
	defer c.mu.Unlock()
	c.cache[order.OrderUID] = order
}

func (c *orderCache) LoadFromDB(ctx context.Context, repo repository.OrderRepository) error {
	orders, err := repo.GetAll(ctx)
	if err != nil {
		return err
	}

	c.mu.Lock()
	defer c.mu.Unlock()
	for _, order := range orders {
		c.cache[order.OrderUID] = order
	}

	log.Printf("cache: orders loaded successfully: %d", len(orders))
	return nil
}
