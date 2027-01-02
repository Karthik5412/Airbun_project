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
  
  bronze_layer = BashOperator(
    task_id = "bronze_models",
    cwd = "/opt/airflow/airbun",
    bash_command = "dbt run --select bronze"
  )
  
  silver_layer = BashOperator(
    task_id = "silver_models",
    cwd = "/opt/airflow/airbun",
    bash_command = "dbt run --select silver"
  )
  
  gold_layer = BashOperator(
    task_id = "gold_models",
    cwd = "/opt/airflow/airbun",
    bash_command = "dbt run --select gold"
  )
  
  star = BashOperator(
    task_id = "gold_ephemeral_models",
    cwd = "/opt/airflow/airbun",
    bash_command = "dbt run --select models/gold/star_schema"
  )
  
  check = BashOperator(
    task_id = "completion_flag",
    bash_command= "echo 'All Done! :)'"
  )

  rm_uw_dir() >> src_fresh >> bronze_layer >> silver_layer >> [gold_layer , star] >> check 
  
orchestrate()
