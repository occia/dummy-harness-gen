ARG target_base_image
FROM $target_base_image

COPY --from=libcrs . /libCRS
RUN /libCRS/install.sh

COPY oss-crs/generate.sh /usr/local/bin/generate.sh
RUN chmod +x /usr/local/bin/generate.sh

CMD ["/usr/local/bin/generate.sh"]
