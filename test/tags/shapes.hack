// From tree-sitter-language-pack (MIT, Copyright 2025-2026 Kreuzberg, Inc.).
namespace Geometry;
//        ^ definition.module

const float PI_APPROX = 3.14;
//          ^ definition.constant

enum Color: string {
//   ^ definition.enum
  RED = 'red';
//^ definition.constant
  GREEN = 'green';
//^ definition.constant
}

interface Shape {
//        ^ definition.interface
  public function area(): float;
//                ^ definition.method
}

trait Describable {
//    ^ definition.interface
  public function describe(): string {
//                ^ definition.method
    return \get_class($this);
//          ^ reference.call
  }
}

enum class Unit: string {
//         ^ definition.enum
  string METERS = 'm';
//       ^ definition.constant
  string FEET = 'ft';
//       ^ definition.constant
}

abstract enum class Measure: int {
//                  ^ definition.enum
  abstract int BASE;
}

type Point = shape('x' => int, 'y' => int);
//   ^ definition.type

final class Circle implements Shape {
//          ^ definition.class
//                            ^ reference.implementation
  use Describable;

  const int SIDES = 0;
//          ^ definition.constant
  private float $radius;
//              ^ definition.field

  public function __construct(float $radius) {
//                ^ definition.constructor
    $this->radius = $radius;
  }

  public function area(): float {
//                ^ definition.method
    return PI_APPROX * square($this->radius);
//                     ^ reference.call
  }

  public static function unit(): Circle {
//                       ^ definition.method
    return new Circle(1.0);
//             ^ reference.class
  }
}

class UnitCircle extends Circle {
//    ^ definition.class
//                       ^ reference.class
  <<__Override>>
  public function area(): float {
//                ^ definition.method
    return PI_APPROX;
  }
}

function square(float $x): float {
//       ^ definition.function
  return $x * $x;
}

function total_area(vec<Shape> $shapes): float {
//       ^ definition.function
  $sum = 0.0;
  foreach ($shapes as $shape) {
    $sum += $shape->area();
//                  ^ reference.call
  }
  return $sum + Circle::unit()->area();
//                      ^ reference.call
//                              ^ reference.call
}

new module shapes.flat {}
//         ^ definition.module

case type Size = int | float;
//        ^ definition.type

newctx Drawing as [write_props];
//     ^ definition.type
