package test

import "core:fmt"
import "core:slice"
print :: fmt.println
printf :: fmt.printf

main :: proc() {
    
    // ----------------------------------------------------------------------------------
    // 1. The "Password" Brute-Forcer
    // The Goal: Using your PermRep_Iterator, generate all possible 4-character PIN codes using only the digits "1", "2", "3".
    // Tool: PermRep_Iterator (Cartesian Product).
    // The Twist: Print them out and count how many total combinations there are. (It should be 3^4 = 81).
    
    local_array := make([dynamic][]string, context.temp_allocator)
    
    // --------------------------------------------------
    alphabet := []string{"1", "2", "3"}
    it := make_permutations_with_repetition_iterator(alphabet, length=4) 
    
    for next_perm_with_rep(&it) {
        // We must clone the data because it.current gets overwritten next loop!
        saved_combo := slice.clone(it.current, context.temp_allocator)
        append(&local_array, saved_combo)
    }
    // --------------------------------------------------

    print(local_array[:])
    print(len(local_array))

    // OUTPUT:
    // [["1", "1", "1", "1"], ["1", "1", "1", "2"], ["1", "1", "1", "3"], ["1", "1", "2", "1"], ["1", "1", "2", "2"], 
    // ["1", "1", "2", "3"], ["1", "1", "3", "1"], ["1", "1", "3", "2"], ["1", "1", "3", "3"], ["1", "2", "1", "1"], 
    // ["1", "2", "1", "2"], ["1", "2", "1", "3"], ["1", "2", "2", "1"], ["1", "2", "2", "2"], ["1", "2", "2", "3"], 
    // ["1", "2", "3", "1"], ["1", "2", "3", "2"], ["1", "2", "3", "3"], ["1", "3", "1", "1"], ["1", "3", "1", "2"], 
    // ["1", "3", "1", "3"], ["1", "3", "2", "1"], ["1", "3", "2", "2"], ["1", "3", "2", "3"], ["1", "3", "3", "1"], 
    // ["1", "3", "3", "2"], ["1", "3", "3", "3"], ["2", "1", "1", "1"], ["2", "1", "1", "2"], ["2", "1", "1", "3"], 
    // ["2", "1", "2", "1"], ["2", "1", "2", "2"], ["2", "1", "2", "3"], ["2", "1", "3", "1"], ["2", "1", "3", "2"], 
    // ["2", "1", "3", "3"], ["2", "2", "1", "1"], ["2", "2", "1", "2"], ["2", "2", "1", "3"], ["2", "2", "2", "1"], 
    // ["2", "2", "2", "2"], ["2", "2", "2", "3"], ["2", "2", "3", "1"], ["2", "2", "3", "2"], ["2", "2", "3", "3"],
    // ["2", "3", "1", "1"], ["2", "3", "1", "2"], ["2", "3", "1", "3"], ["2", "3", "2", "1"], ["2", "3", "2", "2"], 
    // ["2", "3", "2", "3"], ["2", "3", "3", "1"], ["2", "3", "3", "2"], ["2", "3", "3", "3"], ["3", "1", "1", "1"], 
    // ["3", "1", "1", "2"], ["3", "1", "1", "3"], ["3", "1", "2", "1"], ["3", "1", "2", "2"], ["3", "1", "2", "3"], 
    // ["3", "1", "3", "1"], ["3", "1", "3", "2"], ["3", "1", "3", "3"], ["3", "2", "1", "1"], ["3", "2", "1", "2"], 
    // ["3", "2", "1", "3"], ["3", "2", "2", "1"], ["3", "2", "2", "2"], ["3", "2", "2", "3"], ["3", "2", "3", "1"], 
    // ["3", "2", "3", "2"], ["3", "2", "3", "3"], ["3", "3", "1", "1"], ["3", "3", "1", "2"], ["3", "3", "1", "3"], 
    // ["3", "3", "2", "1"], ["3", "3", "2", "2"], ["3", "3", "2", "3"], ["3", "3", "3", "1"], ["3", "3", "3", "2"], 
    // ["3", "3", "3", "3"]]
    // 81
    // ----------------------------------------------------------------------------------------------------------------


    // 2. The "Menu" Combiner
    // The Goal: You have a list of ingredients: {"Bread", "Cheese", "Tomato", "Ham"}. 
    // Use your Combo_K_Iterator to find every possible sandwich that uses exactly 2 ingredients.
    // Tool: Combo_K_Iterator(ingredients, 2).
    // The Twist: Format the output nicely: "Today's special: Cheese and Ham".

    // --------------------------------------------------
    ingredients := []string{"Bread", "Cheese", "Tomato", "Ham"}
    it_0 := make_combo_k_iterator(ingredients, 2)
    
    for next_combo_k(&it_0) {
        print("Today's special:", it_0.current[0], "and", it_0.current[1])
    }
    // --------------------------------------------------

    // OUTPUT:
    // Today's special: Bread and Cheese
    // Today's special: Bread and Tomato
    // Today's special: Bread and Ham
    // Today's special: Cheese and Tomato
    // Today's special: Cheese and Ham
    // Today's special: Tomato and Ham
    // ----------------------------------------------------------------------------------------------------------------


    // 3. The "Target Sum" Finder
    // The Goal: Given a list of numbers []int{1, 5, 10, 20, 50}, find if there is any pair 
    // (exactly 2 numbers) that sums to exactly 25.
    // Tool: Combo_K_Iterator(numbers, 2).
    // The Twist: Don't just print them; stop the loop early and print "Target Found!" 
    // the moment you hit the first valid pair.

    // --------------------------------------------------
    nums := []int{1, 5, 10, 20, 50}
    target := 25
    it_1 := make_combo_k_iterator(nums, 2)
    
    for next_combo_k(&it_1) {
        if it_1.current[0] + it_1.current[1] == target {
            print("Target Found!", it_1.current[0], "+", it_1.current[1], "=", target)
            break
        }
    }
    // --------------------------------------------------

    // OUTPUT:
    // Target Found! 5 + 20 = 25
    // ----------------------------------------------------------------------------------------------------------------


    // 4. The "Bitmask" subset filter
    // The Goal: Use your PowerSet_Iterator on the set {1, 2, 3, 4}.
    // Tool: PowerSet_Iterator.
    // The Twist: Only print the subsets that have an even number of elements 
    // (e.g., [], [1, 2], [1, 2, 3, 4]). 
    // This is great practice for adding a filter inside your loop.

    nums_0 := []int{1, 2, 3, 4}
    it_2 := make_powerset_iterator(nums_0)

    for next_powerset(&it_2) {
        // check for even number of elements
        if len(it_2.current) % 2 == 0 {
            print(it_2.current)
        }
    }

    // OUTPUT:
    // []
    // [1, 2]
    // [1, 3]
    // [2, 3]
    // [1, 4]
    // [2, 4]
    // [3, 4]
    // [1, 2, 3, 4]
    // ----------------------------------------------------------------------------------------------------------------


    // 5. The "Alphabetical" Permuter
    // Final boss of Level 1! This one uses a different kind of tool—the 
    // Permutation (no repetitions). This is about re-ordering what you already have.
    // The Goal: Take the string "BAT". Use a permutation iterator to print 
    // every way to rearrange those letters.

    // 1. Start with your string
    word := "BAT"

    // 2. Convert to a mutable slice of bytes ([]u8) 
    // We use clone so we don't try to mutate read-only memory
    data := slice.clone(transmute([]u8)word, context.temp_allocator)

    // 3. The iterator now works on those bytes!
    it_3 := slice.make_permutation_iterator(data)
    defer slice.destroy_permutation_iterator(it_3)

    for slice.permute(&it_3) {
        // `data` is modified in-place (that's why this approach uses less memory)
        // 4. Transmute it back to a string just for printing
        current_str := string(data)
        fmt.printfln("Permutation: %s", current_str)
    }

    // OUTPUT:
    // Permutation: BAT
    // Permutation: ABT
    // Permutation: TBA
    // Permutation: BTA
    // Permutation: ATB
    // Permutation: TAB


    free_all(context.temp_allocator)
}
// END MAIN
// ----------------------------------------------------------------------------------
