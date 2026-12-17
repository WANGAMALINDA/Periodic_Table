#!/bin/bash

PSQL=(psql --username=freecodecamp --dbname=periodic_table --tuples-only --no-align --quiet --field-separator='|')

if [[ $# -ne 1 ]]; then
  echo "Please provide an element as an argument."
  exit 0
fi

if [[ $1 =~ ^[0-9]+$ ]]; then
  condition="elements.atomic_number = $1"
elif [[ $1 =~ ^[a-zA-Z]+$ ]]; then
  condition="LOWER(elements.symbol) = LOWER('$1') OR LOWER(elements.name) = LOWER('$1')"
else
  echo "I could not find that element in the database."
  exit 0
fi

query="SELECT elements.atomic_number, elements.symbol, elements.name, types.type,
              properties.atomic_mass, properties.melting_point_celsius,
              properties.boiling_point_celsius
       FROM elements
       JOIN properties USING (atomic_number)
       JOIN types USING (type_id)
       WHERE $condition;"

if ! element=$("${PSQL[@]}" --command="$query"); then
  exit 1
fi

if [[ -z $element ]]; then
  echo "I could not find that element in the database."
  exit 0
fi

IFS='|' read -r atomic_number symbol name type atomic_mass melting_point boiling_point <<< "$element"
echo "The element with atomic number $atomic_number is $name ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point celsius and a boiling point of $boiling_point celsius."
