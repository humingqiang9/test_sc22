<?php

class MagicClass
{
    private $properties = [];

    // Magic method to set property value
    public function __set($name, $value)
    {
        echo "Setting property '$name' to '$value'\n";
        $this->properties[$name] = $value;
    }

    // Magic method to get property value
    public function __get($name)
    {
        echo "Getting property '$name'\n";
        if (array_key_exists($name, $this->properties)) {
            return $this->properties[$name];
        }
        return null;
    }

    // Magic method to check if property exists
    public function __isset($name)
    {
        echo "Checking if property '$name' is set\n";
        return isset($this->properties[$name]);
    }

    // Magic method to unset property
    public function __unset($name)
    {
        echo "Unsetting property '$name'\n";
        unset($this->properties[$name]);
    }

    // Magic method called when object is treated as string
    public function __toString()
    {
        return "MagicClass instance with properties: " . json_encode($this->properties);
    }

    // Magic method called when object is called as function (if it implements __invoke)
    public function __invoke($param = null)
    {
        return "Object invoked with parameter: $param";
    }

    // Magic method called when object is cloned
    public function __clone()
    {
        echo "Object is being cloned\n";
        $this->properties['cloned_at'] = date('Y-m-d H:i:s');
    }

    // Magic method called when object is serialized
    public function __sleep()
    {
        echo "Object is being serialized\n";
        return array_keys($this->properties);
    }

    // Magic method called when object is unserialized
    public function __wakeup()
    {
        echo "Object has been unserialized\n";
        if (!isset($this->properties)) {
            $this->properties = [];
        }
    }

    // Magic method called when method doesn't exist
    public function __call($name, $arguments)
    {
        echo "Calling undefined method '$name' with arguments: " . implode(', ', $arguments) . "\n";
        return "Method $name not found but handled gracefully";
    }

    // Magic method called for static method calls to undefined methods
    public static function __callStatic($name, $arguments)
    {
        echo "Calling undefined static method '$name' with arguments: " . implode(', ', $arguments) . "\n";
        return "Static method $name not found but handled gracefully";
    }
}

// Example usage:
$obj = new MagicClass();

// Using __set
$obj->name = "John Doe";
$obj->age = 30;

// Using __get
echo $obj->name . "\n"; // Outputs: John Doe

// Using __isset
var_dump(isset($obj->name)); // Outputs: bool(true)

// Using __unset
unset($obj->age);

// Using __toString
echo $obj . "\n";

// Using __invoke (if we add the __invoke method)
$obj2 = new MagicClass();
$obj2->dynamicProp = "Dynamic";
echo $obj2("test") . "\n";

// Using __call
echo $obj->undefinedMethod("arg1", "arg2") . "\n";

// Cloning object to demonstrate __clone
$clonedObj = clone $obj;

// Serialize/unserialize to demonstrate __sleep/__wakeup
$serialized = serialize($obj);
$unserialized = unserialize($serialized);

// Using __callStatic
echo MagicClass::undefinedStaticMethod("staticArg1", "staticArg2") . "\n";