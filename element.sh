#!/bin/bash

if [[ $# -eq 0 ]]; then
  echo "Please provide an element as an argument."
  exit 0
fi

if [[ $# -ne 1 || ! "$1" =~ ^([0-9]+|[A-Za-z]+)$ ]]; then
  echo "I could not find that element in the database."
  exit 0
fi

query="SELECT e.atomic_number, e.symbol, e.name, t.type, p.atomic_mass,
              p.melting_point_celsius, p.boiling_point_celsius
       FROM elements AS e
       JOIN properties AS p USING (atomic_number)
       JOIN types AS t USING (type_id)
       WHERE e.atomic_number::text = '$1'
          OR LOWER(e.symbol) = LOWER('$1')
          OR LOWER(e.name) = LOWER('$1');"

if ! result=$(psql \
  --no-psqlrc \
  --username=freecodecamp \
  --dbname=periodic_table \
  --tuples-only \
  --no-align \
  --quiet \
  --field-separator='|' \
  --set=ON_ERROR_STOP=1 \
  --command="$query"); then
  exit 1
fi

if [[ -z $result ]]; then
  echo "I could not find that element in the database."
  exit 0
fi

IFS='|' read -r atomic_number symbol name type atomic_mass melting_point boiling_point <<< "$result"
echo "The element with atomic number $atomic_number is $name ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point celsius and a boiling point of $boiling_point celsius."
