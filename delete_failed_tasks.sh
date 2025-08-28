for URL in $(curl -s -k http://localhost/tasks/registrations | jq -r '.[].taskURL'); do
    STATUS=$(curl -s -k "$URL" | jq -r '.status')
    if [[ "${STATUS^^}" == "FAILED" ]]; then
        TASK_ID=$(basename "$URL")
        echo "🗑️  Eliminando task fallita: $TASK_ID (status: $STATUS)"
        curl -s -k -X DELETE "http://localhost/tasks/registrations/$TASK_ID"
    fi
done

