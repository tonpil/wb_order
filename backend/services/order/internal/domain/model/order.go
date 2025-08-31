package model

import "time"

type Order struct {
	ID          uint   `gorm:"primaryKey" json:"-"`
	OrderUID    string `gorm:"uniqueIndex;not null" json:"order_uid"`
	TrackNumber string `gorm:"type:varchar(64);not null" json:"track_number" validate:"required"`
	Entry       string `gorm:"type:varchar(32)" json:"entry"`

	DeliveryID uint     `json:"-"`
	Delivery   Delivery `json:"delivery" gorm:"constraint:OnUpdate:CASCADE,OnDelete:CASCADE;" validate:"required,dive"`

	PaymentID uint    `json:"-"`
	Payment   Payment `json:"payment" gorm:"constraint:OnUpdate:CASCADE,OnDelete:CASCADE;" validate:"required,dive"`

	Items []Item `gorm:"foreignKey:OrderID;constraint:OnUpdate:CASCADE,OnDelete:CASCADE;" json:"items"`

	Locale          string    `gorm:"type:varchar(16)" json:"locale"`
	InternalSig     string    `gorm:"type:varchar(256)" json:"internal_signature"`
	CustomerID      string    `gorm:"type:varchar(64)" json:"customer_id"`
	DeliveryService string    `gorm:"type:varchar(64)" json:"delivery_service"`
	ShardKey        string    `gorm:"type:varchar(8)" json:"shardkey"`
	SmID            int       `json:"sm_id"`
	DateCreated     time.Time `json:"date_created" validate:"required"`
	OofShard        string    `gorm:"type:varchar(8)" json:"oof_shard"`

	CreatedAt time.Time `json:"-"`
	UpdatedAt time.Time `json:"-"`
}

type Delivery struct {
	ID      uint   `gorm:"primaryKey" json:"-"`
	Name    string `gorm:"type:varchar(128);not null" json:"name" validate:"required"`
	Phone   string `gorm:"type:varchar(32);not null" json:"phone" validate:"required"`
	Zip     string `gorm:"type:varchar(16)" json:"zip"`
	City    string `gorm:"type:varchar(64);not null" json:"city" validate:"required"`
	Address string `gorm:"type:varchar(255);not null" json:"address" validate:"required"`
	Region  string `gorm:"type:varchar(64)" json:"region"`
	Email   string `gorm:"type:varchar(128);not null" json:"email" validate:"required,email"`
}

type Payment struct {
	ID           uint    `gorm:"primaryKey" json:"-"`
	Transaction  string  `gorm:"type:varchar(64);not null" json:"transaction" validate:"required"`
	RequestID    string  `gorm:"type:varchar(64)" json:"request_id"`
	Currency     string  `gorm:"type:char(3);not null" json:"currency" validate:"required,len=3"`
	Provider     string  `gorm:"type:varchar(64);not null" json:"provider" validate:"required"`
	Amount       float64 `gorm:"not null" json:"amount" validate:"required,gt=0"`
	PaymentDt    int64   `gorm:"not null" json:"payment_dt" validate:"required"`
	Bank         string  `gorm:"type:varchar(64)" json:"bank"`
	DeliveryCost float64 `gorm:"not null" json:"delivery_cost" validate:"gte=0"`
	GoodsTotal   float64 `gorm:"not null" json:"goods_total" validate:"gte=0"`
	CustomFee    float64 `gorm:"not null" json:"custom_fee" validate:"gte=0"`
}

type Item struct {
	D           int64   `gorm:"primaryKey;autoIncrement" json:"-"`
	OrderID     int64   `gorm:"index" json:"-"`
	ChrtID      int64   `gorm:"not null" json:"chrt_id" validate:"required"`
	TrackNumber string  `gorm:"type:varchar(64)" json:"track_number"`
	Price       float64 `gorm:"not null" json:"price" validate:"required,gt=0"`
	Rid         string  `gorm:"type:varchar(64)" json:"rid"`
	Name        string  `gorm:"type:varchar(128);not null" json:"name" validate:"required"`
	Sale        int     `json:"sale"`
	Size        string  `gorm:"type:varchar(32)" json:"size"`
	TotalPrice  float64 `gorm:"not null" json:"total_price" validate:"required,gte=0"`
	NmID        int64   `json:"nm_id"`
	Brand       string  `gorm:"type:varchar(64)" json:"brand"`
	Status      int     `json:"status"`
}
