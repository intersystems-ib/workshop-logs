Class Workshop.Msg.LogLine Extends Ens.Request
{

Property RawLine As %String(MAXLEN = 10000);

Property LogDateRaw As %String(MAXLEN = 6);

Property LogTimeRaw As %String(MAXLEN = 6);

Property FileCounter As %Integer;

Property LogLevel As %String(MAXLEN = 10);

Property Description As %String(MAXLEN = 10000);

Property SourceFilename As %String(MAXLEN = 512);

Property LineNumber As %Integer;

Storage Default
{
<Data name="LogLineDefaultData">
<Subscript>"LogLine"</Subscript>
<Value name="1">
<Value>RawLine</Value>
</Value>
<Value name="2">
<Value>LogDateRaw</Value>
</Value>
<Value name="3">
<Value>LogTimeRaw</Value>
</Value>
<Value name="4">
<Value>FileCounter</Value>
</Value>
<Value name="5">
<Value>LogLevel</Value>
</Value>
<Value name="6">
<Value>Description</Value>
</Value>
<Value name="7">
<Value>SourceFilename</Value>
</Value>
<Value name="8">
<Value>LineNumber</Value>
</Value>
</Data>
<DefaultData>LogLineDefaultData</DefaultData>
<Type>%Storage.Persistent</Type>
}

}
