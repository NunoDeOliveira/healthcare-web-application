

Check the state of resouces

```bash
az deployment operation sub list   --name medicore-workload   --query "[].{Recurso:properties.targetResource.resourceName,Estado:properties.provisioningState}"   -o table
```


