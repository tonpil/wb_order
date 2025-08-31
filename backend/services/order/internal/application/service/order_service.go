package service

import (
	"context"
	"errors"
	"order_service/internal/application/validation"
	"order_service/internal/domain/model"
	"order_service/internal/domain/repository"
	prjerror "order_service/internal/error"
	"order_service/internal/infrastracture/cache"

	"gorm.io/gorm"
)

type OrderService interface {
	CreateOrder(ctx context.Context, order model.Order) error
	GetOrder(ctx context.Context, uid string) (*model.Order, error)
}

type orderService struct {
	orderRepo repository.OrderRepository
	cache     cache.OrderCache
}

func NewOrderService(
	orderRepo repository.OrderRepository,
	cache cache.OrderCache,
) *orderService {
	return &orderService{
		orderRepo: orderRepo,
		cache:     cache,
	}
}

func (s *orderService) CreateOrder(ctx context.Context, order model.Order) error {
	if err := validation.ValidateOrder(&order); err != nil {
		return err
	}

	_, err := s.orderRepo.GetByUID(ctx, order.OrderUID)
	if err != nil && !errors.Is(err, gorm.ErrRecordNotFound) {
		return err
	} else if err == nil {
		return prjerror.ErrOrderAlreadyExists
	}

	if err := s.orderRepo.Create(ctx, &order); err != nil {
		return err
	}

	s.cache.Set(&order)

	return nil
}

func (s *orderService) GetOrder(ctx context.Context, uid string) (*model.Order, error) {

	order, ok := s.cache.Get(uid)
	if ok {
		return order, nil
	}

	order, err := s.orderRepo.GetByUID(ctx, uid)
	if err != nil {
		if errors.Is(err, gorm.ErrRecordNotFound) {
			return nil, prjerror.ErrOrderNotFound
		}
		return nil, err
	}

	s.cache.Set(order)

	return order, nil
}
