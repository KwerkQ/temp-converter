package main

import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

main :: proc() {
	choice_str: string
	fmt.println("Do you wish to convert from (1)celsius or from (2)farenheit?")
	for {
		choice_buf: [256]byte
		choice_bytes, _ := os.read(os.stdin, choice_buf[:])
		choice_str = string(choice_buf[:choice_bytes])
		choice_str = strings.trim_right(choice_str, "\r\n")
		if choice_str == "1" ||
		   choice_str == "2" ||
		   choice_str == "celsius" ||
		   choice_str == "farenheit" {
			break
		} else {
			fmt.println("please enter a valid number or choice")
		}
	}

	fmt.println("Enter the temperature (number please): ")
	temp: f32
	for {
		temp_buf: [256]byte
		temp_bytes, _ := os.read(os.stdin, temp_buf[:])
		temp_str := string(temp_buf[:temp_bytes])
		temp_str = strings.trim_right(temp_str, "\r\n")

		tempp, ok := strconv.parse_f32(temp_str)
		if !ok {
			fmt.eprintln(
				"Invalid input for temperature! It should be a number - not whatever you entered there!",
			)
		} else {
			temp = tempp
			break
		}
	}
	new_temp: f32
	if choice_str == "1" || choice_str == "farenheit" {
		new_temp = (temp * 9 / 5) + 32
	}
	if choice_str == "2" || choice_str == "celsius" {
		new_temp = (temp - 32) * 5 / 9
	}

	fmt.println("This is the final temperature:", new_temp)
}
