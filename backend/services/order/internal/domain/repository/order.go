package repository

import (
	"context"
	"order_service/internal/domain/model"
)

type OrderRepository interface {
	Create(ctx context.Context, order *model.Order) error
	GetByUID(ctx context.Context, uid string) (*model.Order, error)
	GetAll(ctx context.Context) ([]*model.Order, error)
}
