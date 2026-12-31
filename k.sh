echo "$1" | subdog --silent | tee -a list



subfaster -d $1 -silent | tee -a list
cat list | uniq | sort -u | httpx --mc 200 -t 300 | tee -a sub2.txt
rm list

wc sub2.txt

githubupdate

echo "done ---- $1  " | notify
