echo "$1" | subdog --silent | tee -a list



subfaster -d $1 -silent | tee -a list
cat list | uniq | sort -u | httpx --mc 200 -t 100 | tee -a sub.txt
rm list

wc sub.txt

ghupdate
