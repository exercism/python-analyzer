FROM python:3.15.2-alpine3.24

# Set default requirements file
ARG REQUIREMENTS_FILE=requirements.txt

# Don't write bytecode when Python runs, and don't buffer output.
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1

COPY ${REQUIREMENTS_FILE} requirements.txt
COPY vendor/ ./vendor/

RUN apk add --no-cache bash

# Pip compiles each package to bytecode as it installs it, so every run
# starts pytest and its dependencies from compiled files instead of compiling
# them from source first.
RUN --mount=type=cache,target=/root/.cache/pip pip install -r /requirements.txt \
&& pip install --no-cache-dir --force-reinstall --no-deps ./vendor/dill-*.whl

#COPY vendor/dill /tmp/dill
#RUN pip install --no-cache-dir --upgrade --force-reinstall /tmp/dill \
#    && rm -rf /tmp/dill

COPY . /opt/analyzer

# Compile the runner to bytecode now, so runs don't compile it. The
# checked-hash files stay valid however the file times change.
RUN python3 -m compileall -x '/pylint_data/' -q --invalidation-mode=checked-hash /opt/analyzer/lib/ /opt/analyzer/bin

WORKDIR /opt/analyzer

ENTRYPOINT ["sh","/opt/analyzer/bin/run.sh"]
