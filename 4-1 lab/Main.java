abstract class Shape
{
    abstract double getArea();
}

class Circle extends Shape
{
    private double radius=1;

    public double getArea()
    {
        return Math.PI*radius*radius;
    }
}

class Rectangle extends Shape
{
    private double width=2;
    private double height=1.5;

    public double getArea()
    {
        return width*height;
    }
}

class Triangle extends Shape
{
    private double a=3;
    private double b=4;
    private double c=5;

    public double getArea()
    {
        double s=(a+b+c)/2;
        return Math.sqrt(s*(s-a)*(s-b)*(s-c));
    }
}

class ShapeFactory
{
    public Shape createShape(String type)
    {
        if(type.equalsIgnoreCase("circle"))
            return new Circle();

        if(type.equalsIgnoreCase("rectangle"))
            return new Rectangle();

        if(type.equalsIgnoreCase("triangle"))
            return new Triangle();

        return null;
    }
}

public class Main
{
    public static void main(String[] args)
    {
        ShapeFactory factory=new ShapeFactory();

        Shape circle=factory.createShape("circle");
        Shape rectangle=factory.createShape("rectangle");
        Shape triangle=factory.createShape("triangle");

        System.out.println(circle.getArea());
        System.out.println(rectangle.getArea());
        System.out.println(triangle.getArea());
    }
}