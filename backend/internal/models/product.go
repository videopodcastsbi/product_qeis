package models

type Product struct {
	ID            string  `json:"id" db:"id"`
	ProductCode   string  `json:"product_code" db:"product_code"`
	ProductName   string  `json:"product_name" db:"product_name"`
	Category      string  `json:"category" db:"category"`
	Unit          string  `json:"unit" db:"unit"`
	StockQuantity int     `json:"stock_quantity" db:"stock_quantity"`
	MinimumStock  int     `json:"minimum_stock" db:"minimum_stock"`
	Price         float64 `json:"price" db:"price"`
	Description   string  `json:"description" db:"description"`
	Manufacturer  string  `json:"manufacturer" db:"manufacturer"`
	ExpiredDate   string  `json:"expired_date" db:"expired_date"` // Keeping as string for simplicity in JSON, or could be time.Time
	IsBPJSCovered bool    `json:"is_bpjs_covered" db:"is_bpjs_covered"`
	IsActive      bool    `json:"is_active" db:"is_active"`
	ImageUrl      string  `json:"image_url" db:"image_url"`
	CreatedAt     string  `json:"created_at" db:"created_at"`
	UpdatedAt     string  `json:"updated_at" db:"updated_at"`
}
