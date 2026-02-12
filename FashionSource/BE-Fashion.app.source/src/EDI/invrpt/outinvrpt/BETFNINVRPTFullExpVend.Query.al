query 5079204 "BET FN INVRPT Full Exp. Vend."
{
    QueryType = Normal;
    Caption = 'OUT INVRPT Full Exp. Vendors';
    Access = Public;
    Permissions = tabledata "BET FN EDI Partner" = r,
                  tabledata Vendor = r;

    elements
    {
        dataitem(EDIPartner; "BET FN EDI Partner")
        {
            column(EDIPartnerCode; Code)
            {

            }
            filter(FullExportCalcSchedule; "Full Export Calc. Schedule")
            {
            }

            filter(CreateOUTINVRPTInventory; "Create OUT INVRPT Inventory")
            {
            }

            filter(OUTINVRPTFullExport; "OUT INVRPT Full Export")
            {
            }

            dataitem(Vendor; Vendor)
            {
                DataItemLink = "BET FN EDI Partner Code" = EDIPartner.Code;
                SqlJoinType = InnerJoin;

                column(VendorNo; "No.")
                {
                }
            }
        }
    }
}