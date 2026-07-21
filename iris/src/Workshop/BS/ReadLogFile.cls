Class Workshop.BS.ReadLogFile Extends Ens.BusinessService
{

Parameter ADAPTER = "EnsLib.File.InboundAdapter";

Property TargetConfigName As %String(MAXLEN = 100) [ InitialExpression = "Rule.RouteLogLines" ];

Parameter SETTINGS = "TargetConfigName:Basic";

Method OnProcessInput(pInput As %Stream.Object, Output pOutput As %RegisteredObject) As %Status
{
    Set tSC = $$$OK

    Try {
        Set tSourcePath = ""
        If $IsObject(..Adapter) {
            Set tSourcePath = ..Adapter.FilePath
        }

        Set tLineNumber = 0

        Do pInput.Rewind()

        While 'pInput.AtEnd {
            Set tLine = pInput.ReadLine()
            Set tLineNumber = tLineNumber + 1

            Set tMsg = ..ParseLine(tLine, tSourcePath, tLineNumber)

            If $IsObject(tMsg) {
                Set tSC = ..SendRequestAsync(..TargetConfigName, tMsg)
                Quit:$$$ISERR(tSC)
            }
        }
    }
    Catch ex {
        Set tSC = ex.AsStatus()
    }

    Quit tSC
}

ClassMethod ParseLine(pLine As %String, pFilename As %String = "", pLineNumber As %Integer = 0) As Workshop.Msg.LogLine
{
    Quit:pLine="" ""

    Set tDate = $Piece(pLine, " ", 1)
    Set tTime = $Piece(pLine, " ", 2)
    Set tCounter = $Piece(pLine, " ", 3)
    Set tLevel = $Piece(pLine, " ", 4)
    Set tDescription = $Piece(pLine, " ", 5, *)

    Quit:tDate="" ""
    Quit:tTime="" ""
    Quit:tCounter="" ""
    Quit:tLevel="" ""

    Set tMsg = ##class(Workshop.Msg.LogLine).%New()

    Set tMsg.RawLine = pLine
    Set tMsg.LogDateRaw = tDate
    Set tMsg.LogTimeRaw = tTime
    Set tMsg.FileCounter = +tCounter
    Set tMsg.LogLevel = tLevel
    Set tMsg.Description = tDescription
    Set tMsg.SourceFilename = pFilename
    Set tMsg.LineNumber = pLineNumber

    Quit tMsg
}

}
