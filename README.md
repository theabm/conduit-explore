# Conduit 

An exploratory jupyter notebook to explore the [conduit](https://llnl-conduit.readthedocs.io/en/latest/tutorial_python.html) library. 

# Run

The easiest way is to use nix and the provided `shell.nix` file. 

Otherwise, install the main dependencies (some dependencies are included for future exploration).

The main file is the jupyter notebook.

## Python-Cpp Interoperability Example

If you want to run the `python-cpp interoperability` example, then you should clone conduit and 
then build the example.

Below are the commands you should run: (note that `$CONDUIT_DIR` is defined in `shell.nix`):

``` sh
git clone https://github.com/LLNL/conduit
cd conduit
git checkout 4d02f1048f41b39b60e963e081c47cf374844976
cd src/examples/cpp_fort_and_py
mkdir build
cd build
cmake -DCONDUIT_DIR=$CONDUIT_DIR ../
make conduit_cpp_and_py_ex
./conduit_cpp_and_py_ex
```

The output should look like this:

```
Hello from C++, here is the Node we created:

values: [1.0, 2.0, 3.0, 4.0]
shape: [2, 2]

[/home/andres/conduit/conduit/src/examples/cpp_fort_and_py/python_interpreter.cpp : 533]
 PythonInterpreter::run_script print(my_node)

values: [1.0, 2.0, 3.0, 4.0]
shape: [2, 2]

[/home/andres/conduit/conduit/src/examples/cpp_fort_and_py/python_interpreter.cpp : 533]
 PythonInterpreter::run_script import numpy
[/home/andres/conduit/conduit/src/examples/cpp_fort_and_py/python_interpreter.cpp : 533]
 PythonInterpreter::run_script vals_view = my_node['values'].reshape(my_node['shape'])
[/home/andres/conduit/conduit/src/examples/cpp_fort_and_py/python_interpreter.cpp : 533]
 PythonInterpreter::run_script print('Hello from Python, here is the vals_view')
Hello from Python, here is the vals_view
[/home/andres/conduit/conduit/src/examples/cpp_fort_and_py/python_interpreter.cpp : 533]
 PythonInterpreter::run_script print(vals_view)
[[1. 2.]
 [3. 4.]]
[/home/andres/conduit/conduit/src/examples/cpp_fort_and_py/python_interpreter.cpp : 533]
 PythonInterpreter::run_script my_py_node = conduit.Node()
my_py_node['values'] = [10.0,20.0,30.0,40.0]
my_py_node['shape']  = [2,2]
print('Hello from python, I created:')
print(my_py_node)

Hello from python, I created:

values: [10.0, 20.0, 30.0, 40.0]
shape: [2, 2]

Hello from C++, here is the Node we got from python:

values: [10.0, 20.0, 30.0, 40.0]
shape: [2, 2]

double free or corruption (!prev)
fish: Job 1, './conduit_cpp_and_py_ex' terminated by signal SIGABRT (Abort)
```

The last error is due to lack of proper clean up at the end. Its not essential to be able to play with 
the main concepts.
