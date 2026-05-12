#!/bin/zsh

LDAPS="ldaps://vds-prod.kroger.com"
LDAPU="cn=svcdlp,ou=admin,ou=services,o=kroger"
LDAPP="vat7Afetus"

set -e

if [[ $# -ne 2 ]]; then
  echo "Usage: ./ldap.zsh <id> <type>"
  echo "Usage: ./ldap.zsh [<uid>|<cn>|<email>] ['user'|'group'|'email'"]
  echo
fi

if [[ $# -eq 2 ]]; then

ID=$1
TYPE=$2


echo
echo "ID:   [${ID}]"
echo "TYPE: [${TYPE}]"
echo "---------------"

if [[ $TYPE = "user" ]]; then
  LDAPF="(&(objectclass=person)(uid=$ID))"

elif [[ $TYPE = "group" ]]; then
  LDAPF="(&(objectclass=Person)(groupMembership=cn=$ID,ou=People,o=Kroger))"

elif [[ $TYPE = "email" ]]; then
  LDAPF="(&(objectclass=person)(mail=$ID))"

else
  echo "needs valid search type as second param: user, group or email"
  exit 0
fi

ldapsearch -x -H $LDAPS -D $LDAPU -w $LDAPP -b cn=av2314_dynatrace,cn=applicationviews $LDAPF groupMembership manager mail kdivno title fullName uid
#ldapsearch -x -h $LDAPS -D $LDAPU -w $LDAPP -b ou=people,o=kroger $LDAPF fullName

fi

set +e
