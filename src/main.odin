package main

import "app"

main :: proc()
{
    ok := app.init()
    if ok do app.run()
    app.shutdown()
}