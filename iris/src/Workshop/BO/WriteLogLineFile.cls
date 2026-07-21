Class Workshop.BO.WriteLogLineFile Extends Ens.BusinessOperation
{

Parameter ADAPTER = "EnsLib.File.OutboundAdapter";

Property OutputFilename As %String(MAXLEN = 255) [ InitialExpression = "warn_output.txt" ];

Parameter SETTINGS = "OutputFilename:Basic";

Method OnMessage(pRequest As Workshop.Msg.LogLine, Output pResponse As Ens.Response) As %Status
{
    Set tSC = $$$OK

    Try {
        Set tOutLine = pRequest.LogDateRaw _ " " _
                     pRequest.LogTimeRaw _ " " _
                     pRequest.FileCounter _ " " _
                     pRequest.LogLevel _ " " _
                     pRequest.Description

        Set tStream = ##class(%Stream.GlobalCharacter).%New()
        Do tStream.WriteLine(tOutLine)
        Do tStream.Rewind()

        // Append: añade la línea al fichero de salida
        Set tSC = ..Adapter.PutStream(..OutputFilename, tStream, "A")
    }
    Catch ex {
        Set tSC = ex.AsStatus()
    }

    Quit tSC
}

}
