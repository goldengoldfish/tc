# tiny clock
Really tiny program that simply loops over the time. Intended for background usage in status bars and the like, such as swaybar. 
All configuration is done within the main .c file, but at that point you might as well write the whole thing yourself.

## Motivation
The objective of this project was initially to save a trivial amount of memory from the default clock in sway. `sh -c while date +'%Y-%m-%d %X'; do sleep 1; done` uses ~5.1M, ticl uses only ~1.6M. However, I decided this would also be a good opportinity to learn how to make a rudimentary Makefile, hence why the it's just as long as the program. 

## Installation
```sh
git clone https://github.com/goldengoldfish/ticl
cd ticl
make install
```
