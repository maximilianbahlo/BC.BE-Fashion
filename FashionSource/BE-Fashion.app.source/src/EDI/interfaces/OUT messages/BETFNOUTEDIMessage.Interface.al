interface "BET FN OUT EDI Message"
{
    Access = Public;

    /// <summary>
    /// checks if the EDI Document must be sent
    /// </summary>
    /// <param name="SourceType">source type of the EDI document (depending on the EDI document type und called by parameters)</param>
    /// <param name="SourceSubtype">source subtype of the EDI document (depending on the EDI document type und called by parameters)</param>
    /// <param name="SourceNo">source no of the EDI document (depending on the EDI document type und called by parameters)</param>
    /// <param name="EDIDocumentType">the EDI document type (the OUT message type)</param>
    /// <param name="IsManualCall">true if the procedure not called out of a process, otherwise false</param>
    /// <param name="CalledBy">defines the process that calls the procedure (depends on the EDI Document Type)</param>
    /// <param name="ErrorText">receives the error text in case of an error</param>
    /// <returns>true if the procedure is executed successfully, otherwise false</returns>
    procedure CheckSendEdiDocument(SourceType: Integer; SourceSubtype: Integer; SourceNo: Code[20]; EDIDocumentType: Enum "BET FN EDI OUT Document Type"; IsManualCall: Boolean; CalledBy: Enum "BET FN EDI OUT Processing Type"; var ErrorText: Text): Boolean;

    /// <summary>
    /// creates an EDI Document
    /// </summary>
    /// <param name="BETFNEDIExportHandler">the export handler to create the document for</param>
    procedure ProcessEntryForCreation(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler");

    /// <summary>
    /// exports EDI Documents
    /// </summary>
    /// <param name="BETFNEDIExportHandler">all handlers in the filter will be exported, filters for the EDI Document and Status field are added</param>
    /// <param name="ThrowError">true if errors should no be caught, otherwise false</param>
    /// <param name="ErrorText">if errors are caught, this receives the error text</param>
    /// <returns>true if the procedure is executed successfully, otherwise false</returns>
    procedure ProcessEntryForExport(var BETFNEDIExportHandler: Record "BET FN EDI Export Handler"; ThrowError: Boolean; var ErrorText: Text): Boolean;

    /// <summary>
    /// clears the given EDI Document so that it can be re-exported
    /// </summary>
    /// <param name="RecordVariant">the EDI document (depending on the OUT message type) as a record</param>
    procedure ResetForNewExport(var RecordVariant: Variant);

    /// <summary>
    /// opens the page of the OUT document of the given export handler
    /// </summary>
    /// <param name="BETFNEDIExportHandler">the export handler (OUT document must be assigned)</param>
    procedure OpenDocuments(BETFNEDIExportHandler: Record "BET FN EDI Export Handler");

    /// <summary>
    /// opens the source document of the given export handler
    /// </summary>
    /// <param name="BETFNEDIExportHandler">the export handler (OUT document must be assigned)</param>
    procedure OpenSourceDocument(BETFNEDIExportHandler: Record "BET FN EDI Export Handler");
}