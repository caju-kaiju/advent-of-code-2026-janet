(def debug false)

(def the-input-file "./day1-input.txt")
(def the-input (string/trim (slurp the-input-file)))

(def the-peg ~{
  :line (number :d+)
  :main (split "\n" :line)})

(def the-numbers (peg/match the-peg the-input))
(def the-counts @{})

(each the-number the-numbers
  (let [the-count (get the-counts the-number 0)]
    (put the-counts the-number (+ 1 the-count))))

(def the-sorted-counts (sorted-by last (pairs the-counts)))
(def the-last-three-keys (map first (slice the-sorted-counts -4)))
(def the-result (reduce * 1 the-last-three-keys))

(if debug
  (do
    (pp the-input)
    (pp the-numbers)
    (pp the-counts)
    (pp the-sorted-counts)
    (pp the-last-three-keys)))

(pp the-result)
