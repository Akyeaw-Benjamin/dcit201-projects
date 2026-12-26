<?php
// Name: Akyeaw Benjamin Kofi
// Student ID: 22475622
// Question 4: Abstraction

declare(strict_types=1);

trait Timestampable {
    public function stamp(string $date): string {
        return "Generated on $date";
    }
}
