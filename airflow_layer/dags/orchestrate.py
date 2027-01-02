from airflow.sdk import dag, task
from airflow.operators.bash import BashOperator


@dag 
def orchestrate():
  
  
  @task.bash 
  def rm_uw_dir():
    return "rm -rf /opt/airflow/airbun/target && rm -rf /opt/airflow/airbun/logs" 
  
  src_fresh = BashOperator(
    task_id = 'dbt_source_freshness',
    cwd = "/opt/airflow/airbun",
    bash_command = 'dbt source freshness'
  )
    
  rm_uw_dir() >> src_fresh
  
orchestrate()
