interface "BET FN Consignment Cleanup"
{
    Access = Public;

    /// <summary>
    /// Find Item Ledgers Entries to Cleanup and create purchase invoice and credit memo when needed
    /// </summary>
    /// <param name="VendorNo">the vendor no. to clean up</param>
    /// <param name="PostingDateFilter">the posting date to filter the item ledger entries for clean up</param>
    /// <param name="PostingDate">the posting date for the documents</param>
    /// <param name="VendorInvoiceNo">the vendor invoice no. for the purchase invoice, can be empty if no purchase invoice is created</param>
    /// <param name="VendorCrMemoNo">the vendor credit memo no. for the purchase credit memo, can be empty if no purchase credit memo is created</param>
    /// <param name="TempPurchaseHeader">recevies the created documents</param>
    /// <returns>true if at least one document was created, otherwise false</returns>
    procedure FindItemLedgerEntriesToCleanup(VendorNo: Code[20]; PostingDateFilter: Text; PostingDate: Date; VendorInvoiceNo: Code[20]; VendorCrMemoNo: Code[20]; var TempPurchaseHeader: Record "Purchase Header" temporary): Boolean

    /// <summary>
    /// posts purchase documents (does a Commit after each document)
    /// </summary>
    /// <param name="TempPurchaseHeader">the documents to post</param>
    procedure PostPurchaseDocuments(var TempPurchaseHeader: Record "Purchase Header" temporary)

    /// <summary>
    /// called upon posting of a purchase invoice and credit memo for every line
    /// </summary>
    /// <param name="PurchaseHeader">the purchase header that is posted</param>
    /// <param name="PurchaseLine">the purchase line that is posted</param>
    /// <param name="RecordVariant">the purchase invoice line oder purchase credit memo line that is posted</param>
    procedure HandlePurchasePost(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; RecordVariant: Variant)
}