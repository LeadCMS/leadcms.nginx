charset utf-8;
${proxyResolverTemplatePlaceholder}
${redirectsTemplatePlaceholder}
${authBlock}

recursive_error_pages on;
error_page 404 $custom_404;

location ~ (^|/)404(?:/index)?\.html$ {
    internal;
    root ${target};
    add_header Cache-Control "public, max-age=0, must-revalidate" always;
    try_files $uri =404;
}

location / {
    root ${target};
    index ${index};
    add_header Cache-Control "public, max-age=0, must-revalidate" always;
    error_page 404 = @custom_404;
    try_files $uri $uri/ =404;
}

location @custom_404 {
    internal;
    root ${target};
    set $custom_404 /404/index.html;
    set $error_path /__missing__;
    set $error_base_1 /__missing__;
    set $error_base_2 /__missing__;
    set $error_base_3 /__missing__;
    set $error_base_4 /__missing__;
    set $error_base_5 /__missing__;
    set $error_base_6 /__missing__;

    if ($uri ~ "^(.+[^/])/?$") { set $error_path $1; }

    if ($error_path ~ "^((?:/[^/]+){1})(?:/.*)?$") { set $error_base_1 $1; }
    if ($error_path ~ "^((?:/[^/]+){2})(?:/.*)?$") { set $error_base_2 $1; }
    if ($error_path ~ "^((?:/[^/]+){3})(?:/.*)?$") { set $error_base_3 $1; }
    if ($error_path ~ "^((?:/[^/]+){4})(?:/.*)?$") { set $error_base_4 $1; }
    if ($error_path ~ "^((?:/[^/]+){5})(?:/.*)?$") { set $error_base_5 $1; }
    if ($error_path ~ "^((?:/[^/]+){6})(?:/.*)?$") { set $error_base_6 $1; }

    if (-f $document_root/404/index.html) { set $custom_404 /404/index.html; }
    if (-f $document_root/404.html) { set $custom_404 /404.html; }

    if (-f $document_root$error_base_1/404/index.html) { set $custom_404 $error_base_1/404/index.html; }
    if (-f $document_root$error_base_1/404.html) { set $custom_404 $error_base_1/404.html; }

    if (-f $document_root$error_base_2/404/index.html) { set $custom_404 $error_base_2/404/index.html; }
    if (-f $document_root$error_base_2/404.html) { set $custom_404 $error_base_2/404.html; }

    if (-f $document_root$error_base_3/404/index.html) { set $custom_404 $error_base_3/404/index.html; }
    if (-f $document_root$error_base_3/404.html) { set $custom_404 $error_base_3/404.html; }

    if (-f $document_root$error_base_4/404/index.html) { set $custom_404 $error_base_4/404/index.html; }
    if (-f $document_root$error_base_4/404.html) { set $custom_404 $error_base_4/404.html; }

    if (-f $document_root$error_base_5/404/index.html) { set $custom_404 $error_base_5/404/index.html; }
    if (-f $document_root$error_base_5/404.html) { set $custom_404 $error_base_5/404.html; }

    if (-f $document_root$error_base_6/404/index.html) { set $custom_404 $error_base_6/404/index.html; }
    if (-f $document_root$error_base_6/404.html) { set $custom_404 $error_base_6/404.html; }

    if (-f $document_root$error_path/404/index.html) { set $custom_404 $error_path/404/index.html; }
    if (-f $document_root$error_path/404.html) { set $custom_404 $error_path/404.html; }

    return 404;
}

location ~* \.html$ {
    root ${target};
    add_header Cache-Control "public, max-age=0, must-revalidate" always;
    error_page 404 = @custom_404;
    try_files $uri $uri/ =404;
}

location ~* /(page-data|app-data|slice-data)/.*\.json$ {
    root ${target};
    add_header Cache-Control "public, max-age=0, must-revalidate" always;
    try_files $uri =404;
}

location ~* ^/(?:sw\.js|service-worker\.js|manifest\.webmanifest|manifest\.json)$ {
    root ${target};
    add_header Cache-Control "public, max-age=0, must-revalidate" always;
    try_files $uri =404;
}

# Gatsby's content-hashed output, renamed whenever its content changes, so it
# can be cached for good: /static/ holds the hashed copies of images and files
# the site imports, and webpack writes its bundles to the root as
# <name>-<20 hex>.js and styles.<20 hex>.css. ^~ keeps the regexes below from
# taking /static/ over.
location ^~ /static/ {
    root ${target};
    add_header Cache-Control "public, max-age=31536000, immutable" always;
    try_files $uri =404;
}

location ~* "^/[^/]+[-.][0-9a-f]{20}\.(?:js|mjs|css)(?:\.map)?$" {
    root ${target};
    add_header Cache-Control "public, max-age=31536000, immutable" always;
    try_files $uri =404;
}

# Everything else keeps its name when it is replaced (site media under /media/,
# files copied from the site's static/ folder), so browsers re-check it after a
# day.
location ~* \.(js|mjs|css|map|woff2?|ttf|eot|otf|svg|jpg|jpeg|png|webp|avif|gif|ico|mp4|webm)$ {
    root ${target};
    add_header Cache-Control "public, max-age=86400" always;
    try_files $uri =404;
}

${locationTemplatePlaceholder}
