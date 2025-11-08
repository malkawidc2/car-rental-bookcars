# Open Questions

- **MongoDB غير متوفر:** يجب تشغيل Docker Desktop وتنفيذ `docker compose -f docker-compose.dev.yml up -d mongo mongo-express` قبل تشغيل Backend.
- **Backend غير مُشغّل:** بعد تشغيل MongoDB، نفّذ `cd backend && npm run dev` في نافذة PowerShell منفصلة؛ يجب أن يستمع على `localhost:4002`.
- **Frontend/Admin لن يعملان بدون Backend:** الأخطاء `ERR_CONNECTION_REFUSED` في الكونسول تعني أن Axios لا يستطيع الوصول لـ `localhost:4002`؛ راجع سجل backend للتأكد من نجاح الاتصال بـ MongoDB وبدء الخادم.
