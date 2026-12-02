use std::fs;
use std::collections::HashMap;

fn main () {
    let file = "data.txt";
    let contents = fs::read_to_string(file).expect("Should have been able to read file");

    let lines = contents.split("\n");

    let mut map : HashMap<i32, i32> = HashMap::new();
    
    for line in lines {
        let maybeNumber = line.parse::<i32>();

        if let Ok (number) = maybeNumber {
            if let Some(amount) = map.get(&number) {
                map.insert(number, amount + 1);
                continue;
            }

            map.insert(number, 1);
        }
    }

    let mut entries = map.iter().collect::<Vec<_>>();

    entries.sort_by_key(|entry| entry.1);

    entries.reverse();
    
    let mut result = 1;
    
    for (number, _) in entries.into_iter().take(3) {
        println!("number: {:?}", number);
        result *= number;
    }

    println!("{:?}", result);
}
