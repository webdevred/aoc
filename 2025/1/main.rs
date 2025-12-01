use std::fs;

fn strip_first(value: &str) -> &str {
    let mut chars = value.chars();
    chars.next();
    chars.as_str()
}


fn dial(direction : char, value: &str, current_result: i32) -> i32 {
    let clicks : i32 = strip_first(value).parse::<i32>().unwrap();
    let mut new_result : i32 = 0;
    let dr : i32  = current_result + clicks;
    let dl : i32 = current_result - clicks;
    
    if direction == 'R' && dr > 99  {
        new_result = dr - 100;
        loop {
            if new_result > 99  {
                new_result = new_result - 100;
            } else {
                break;
            }
        }   
    } else if direction == 'R' {
        new_result = current_result + clicks;
    } else if direction == 'L' && dl < 0 {
        new_result = dl + 100;
        loop {
            if new_result < 0  {
                new_result = new_result + 100;
            } else {
                break;
            }
        }
    } else if direction == 'L' {
        new_result = current_result - clicks; 
    }
    new_result
}

fn main() {
    let file = "data.txt";
    let contents = fs::read_to_string(file)
        .expect("Should have been able to read the file");
    let lines = contents.split("\n");
    let mut result = 50;
    let mut times_at_zero = 0;
    let mut i = 0;
    
    for line in lines {
        if line == "" {
            continue;
        }
        i = i + 1;
        let direction = line.chars().nth(0);
        if (direction == Some ('R') || direction == Some ('L')) {
            // println!("number: {}", strip_first(line));
            // println!("direction {}", direction.unwrap());
            println!("uwu: i: {} line: {} current result: {}", i, line, result);
            result = dial(direction.unwrap(), line, result);
            if (result == 0) {
                times_at_zero = times_at_zero + 1;
            }
            println!("i: {} line: {} current result: {}", i, line, result);
        }
        // println!("line: {i}  line content: {line}");       
    }
    println!("i: {} times_at_zero: {} current result: {}", i, times_at_zero, result);
}
