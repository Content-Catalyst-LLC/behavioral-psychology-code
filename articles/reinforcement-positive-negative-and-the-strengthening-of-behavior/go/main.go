package main

import (
	"fmt"
	"math"
)

func extinction(initialBehavior, lambda float64, t int) float64 {
	return initialBehavior * math.Exp(-lambda*float64(t))
}

func main() {
	for t := 0; t <= 40; t++ {
		fmt.Printf("%d,%.4f\n", t, extinction(1.0, 0.08, t))
	}
}
