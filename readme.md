3️⃣ Run Everything

From sb-prom-grafana/monitoring/:

docker-compose up --build

	•	Spring Boot app → http://localhost:8080/hello
	•	Prometheus → http://localhost:9090/targets
	•	Grafana → http://localhost:3000

⸻

4️⃣ Configure Grafana
1.	Open Grafana → http://localhost:3000 → login admin/admin
2.	Add Prometheus as a data source:

URL: http://host.docker.internal:9090
Access: Server (default)


	3.	Test → Should show Data source is working ✅

⸻

5️⃣ Add Dashboard
•	Create a panel with metric jvm_memory_used_bytes
•	Or import Spring Boot dashboard ID 4701 (pre-built):

Dashboards → + → Import → Dashboard ID: 4701 → Select Prometheus → Import


	•	You can now monitor:
	•	JVM memory
	•	CPU usage
	•	HTTP requests & latency
	•	Thread pools

⸻

6️⃣ Generate Test Traffic

for i in {1..50}; do curl -s http://localhost:8080/hello > /dev/null; done

Dashboard will update in real-time.

⸻

7️⃣ Stop Everything

docker-compose down


⸻

Notes
•	Docker must have access to the JAR (target/sb-prom-grafana-0.0.1-SNAPSHOT.jar)
•	Prometheus scrapes Spring Boot metrics from springboot-app:8080
•	Grafana connects to Prometheus using the service name inside Docker (http://host.docker.internal:9090)

⸻

This README is ready to commit to Git, and anyone can run the project with:

docker-compose up --build


⸻

If you want, I can also update this README for a fully self-contained Docker build where Maven builds the JAR inside Docker, so no local build is needed at all.

Do you want me to do that?