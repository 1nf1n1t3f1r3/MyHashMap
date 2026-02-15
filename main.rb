class HashMap
  attr_reader :load_factor, :capacity

  # Initialize with default load factor and capacity
  def initialize
    @load_factor = 0.75
    @capacity = 16
    @buckets = Array.new(@capacity) { [] } # each bucket is an array to handle collisions
    @size = 0
  end

  # Hash function: takes a string key and produces a numeric hash code
  def hash(key)
    hash_code = 0
    prime_number = 31

    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }

    hash_code
  end

  # Set a key-value pair. Update value if key exists. Handle collisions.
  def set(key, value)
    # Step 1: Compute bucket index
    index = hash(key) % @capacity
    bucket = @buckets[index]

    # Step 2: Check if the key already exists in the bucket
    bucket.each do |entry|
      if entry[0] == key
        entry[1] = value # Update the value
        return
      end
    end

    # Step 3: Key doesn't exist, append new key-value pair
    bucket << [key, value]
    @size += 1

    # # Step 4: Resize if load factor exceeded
    # if @size.to_f / @capacity > @load_factor
    #   resize
    # end

    # Step 4: Resize if load factor exceeded
    return unless @size.to_f / @capacity > @load_factor

    resize
  end

  # Get the value associated with a key. Return nil if key not found
  def get(key)
    # Step 1: Compute bucket index
    index = hash(key) % @capacity
    bucket = @buckets[index]

    # Step 2: Check the bucket for the key
    bucket.each do |entry|
      return entry[1] if entry[0] == key
    end

    # Step 3: Key not found
    nil
  end

  # Check if a key exists in the hash map
  def has?(key)
    # TODO: implement has? logic
    #
    # Step 1: Compute bucket index
    index = hash(key) % @capacity
    bucket = @buckets[index]

    # Step 2: Check the bucket for the key
    bucket.each do |entry|
      return true if entry[0] == key
    end

    # Step 3: Key not found
    false
  end

  # Remove a key-value pair by key. Return the removed value or nil
  def remove(key)
    # Step 1: Compute bucket index
    index = hash(key) % @capacity
    bucket = @buckets[index]

    # Step 2/3: Check the bucket for the key and Delete
    bucket.each do |entry|
      next unless entry[0] == key

      value = entry[1]
      bucket.delete(entry) # deletes this exact [key, value] array
      @size -= 1
      return value

      # Step 4: Resize, maybe?
      # if @size.to_f / @capacity < 0.25 && @capacity > 16
      #   resize
      # end
    end
  end

  # Return the number of stored keys
  def length
    # count = 0
    # @buckets.each do |bucket|
    #   count += bucket.size
    # end
    # count
    #
    @size
  end

  # Remove all entries in the hash map by overwriting @buckets
  def clear
    @buckets = Array.new(@capacity) { [] } # reset all buckets to empty arrays
    @size = 0 # reset size counter
  end

  # Return an array of all keys
  def keys
    @buckets.flat_map { |bucket| bucket.map { |entry| entry[0] } }
  end

  # Return an array of all values
  def values
    @buckets.flat_map { |bucket| bucket.map { |entry| entry[1] } }
  end

  # Return an array of [key, value] pairs
  def entries
    @buckets.flat_map { |bucket| bucket.map { |entry| [entry[0], entry[1]] } }
  end

  # Handle growing the buckets array if load factor exceeded
  def resize
    old_buckets = @buckets            # save the old buckets
    @capacity *= 2                    # double the capacity
    @buckets = Array.new(@capacity) { [] } # create new empty buckets
    @size = 0 # will recount as we re-add

    # Rehash all existing entries into the new buckets
    old_buckets.each do |bucket|
      bucket.each do |entry|
        key, value = entry
        set(key, value) # reuse our set method to handle placement and size
      end
    end
  end
end

# # Copy Paste?
# class HashSet
#   def initialize
#     @map = HashMap.new
#   end

#   # Add a key to the set
#   def add(key)
#     @map.set(key, true)  # value is just a placeholder
#   end

#   # Remove a key from the set
#   def remove(key)
#     @map.remove(key)
#   end

#   # Check if a key exists in the set
#   def has?(key)
#     @map.has?(key)
#   end

#   # Return an array of all keys in the set
#   def keys
#     @map.keys
#   end

#   # Return the number of keys in the set
#   def length
#     @map.length
#   end

#   # Clear the set
#   def clear
#     @map.clear
#   end
# end
