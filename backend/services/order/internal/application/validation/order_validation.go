package validation

import (
	"errors"
	"fmt"
	"order_service/internal/domain/model"
)

func ValidateOrder(order *model.Order) error {
	if order == nil {
		return errors.New("order is nil")
	}

	if order.OrderUID == "" {
		return errors.New("order_uid is required")
	}

	if order.TrackNumber == "" {
		return errors.New("track_number is required")
	}

	if order.Delivery.Name == "" {
		return errors.New("delivery name is required")
	}
	if order.Delivery.Phone == "" {
		return errors.New("delivery phone is required")
	}
	if order.Delivery.Address == "" {
		return errors.New("delivery address is required")
	}
	if order.Delivery.City == "" {
		return errors.New("delivery city is required")
	}

	if order.Payment.Transaction == "" {
		return errors.New("payment transaction is required")
	}
	if order.Payment.Currency == "" {
		return errors.New("payment currency is required")
	}
	if order.Payment.Amount <= 0 {
		return fmt.Errorf("payment amount must be > 0, got %d", order.Payment.Amount)
	}

	if len(order.Items) == 0 {
		return errors.New("at least one item is required")
	}

	sumOfItems := 0.0
	for i, item := range order.Items {
		sumOfItems += item.TotalPrice
		if item.ChrtID == 0 {
			return fmt.Errorf("item[%d]: chrt_id is required", i)
		}
		if item.Price <= 0 {
			return fmt.Errorf("item[%d]: price must be > 0", i)
		}
		if item.Name == "" {
			return fmt.Errorf("item[%d]: name is required", i)
		}
	}

	if sumOfItems != order.Payment.GoodsTotal {
		return fmt.Errorf("sum of items must be equal to goods total, got %f and %f", sumOfItems, order.Payment.GoodsTotal)
	}

	return nil
}
