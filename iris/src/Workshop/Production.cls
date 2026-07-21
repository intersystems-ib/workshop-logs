Class Workshop.Production Extends Ens.Production
{

XData ProductionDefinition
{
<Production Name="Workshop.Production" LogGeneralTraceEvents="false">
  <Description></Description>
  <ActorPoolSize>2</ActorPoolSize>
  <Item Name="Workshop.BO.WriteLogLineFile" Category="" ClassName="Workshop.BO.WriteLogLineFile" PoolSize="1" Enabled="true" Foreground="false" Comment="" LogTraceEvents="false" Schedule="">
    <Setting Target="Adapter" Name="FilePath">/iris-shared/out/</Setting>
  </Item>
  <Item Name="Workshop.BS.ReadLogFile" Category="" ClassName="Workshop.BS.ReadLogFile" PoolSize="1" Enabled="true" Foreground="false" Comment="" LogTraceEvents="false" Schedule="">
    <Setting Target="Adapter" Name="FilePath">/iris-shared/in/</Setting>
    <Setting Target="Adapter" Name="FileSpec">*.log</Setting>
  </Item>
  <Item Name="Workshop.BP.CheckLogLevel" Category="" ClassName="Workshop.BP.CheckLogLevel" PoolSize="1" Enabled="true" Foreground="false" Comment="" LogTraceEvents="false" Schedule="">
  </Item>
</Production>
}

}
