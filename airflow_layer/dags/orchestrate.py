from airflow.sdk import dag, task

@dag 
def orchestrate():
  
  
  @task.python 
  def task1():
    return "Padding" 
  
  @task.bash
  def task2():
    return "rm -rf /opt/airflow/airbun/target && cd /opt/airflow/airbun && dbt run --project-dir /opt/airflow/airbun" 
    
  task1() >> task2() 
  
orchestrate()
