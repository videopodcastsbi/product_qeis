package db

import (
	"github.com/nedpals/supabase-go"
)

var Client *supabase.Client

func Init(url string, key string) {
	Client = supabase.CreateClient(url, key)
}
