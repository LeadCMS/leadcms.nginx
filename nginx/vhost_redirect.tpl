${proxyResolverTemplatePlaceholder}

location / {
    return ${redirectCode} https://${target}$request_uri;
}

${locationTemplatePlaceholder}