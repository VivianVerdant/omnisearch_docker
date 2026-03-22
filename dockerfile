from alpine:3.23
run apk add --no-cache git g++ make libxml2-dev curl-dev shadow
workdir /usr/local/app
copy ./beaker ./beaker
copy ./omnisearch ./omnisearch 
workdir /usr/local/app/beaker
run make
run make install
workdir /usr/local/app/omnisearch
run make
workdir /usr/local/app/omnisearch
entrypoint ["/usr/local/app/omnisearch/bin/omnisearch"]