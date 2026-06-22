namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

table 5618866 "Item Distr. Creation Type"
{
    DataClassification = CustomerContent;
    Caption = 'Item Distribution Creation Type';
    Extensible = true;
    DataPerCompany = true;
    Access = Public;
    LookupPageId = "Item Distr. Creation Types";
    DrillDownPageId = "Item Distr. Creation Types";
    Permissions =
        tabledata "Item Distr. Creation Type" = RI;

    fields
    {
        field(1; "Matrix Recording Type"; Enum "Matrix Recording Type")
        {
            Caption = 'Matrix Recording Type';
            ToolTip = 'Specifies the type of matrix recording used for item distribution.';
        }

        field(10; "Item Distr. Creation Type"; Enum "Item Distr. Creation Type")
        {
            Caption = 'Item Distribution Creation Type';
            ToolTip = 'Specifies how item distribution records are created in the system.';
        }
    }

    keys
    {
        key(Key1; "Matrix Recording Type")
        {
            Clustered = true;
        }
    }

    internal procedure InitializeItemDistributionTypes()
    begin
        this.InsertDistributionType(Enum::"Matrix Recording Type"::"Size Run Horizontal", Enum::"Item Distr. Creation Type"::"Item Size");
        this.InsertDistributionType(Enum::"Matrix Recording Type"::"Item Lot", Enum::"Item Distr. Creation Type"::"Item Lot");
        this.InsertDistributionType(Enum::"Matrix Recording Type"::"Size Run Vertical", Enum::"Item Distr. Creation Type"::"Item Size");

        this.OnAfterInitializeItemDistributionTypes();
    end;

    /// <summary>
    /// Inserts a new record into the "Item Distr. Creation Type" table with the specified matrix recording type and item distribution creation type. If a record with the same matrix recording type already exists, the function will exit without inserting a new record. This ensures that there is only one record per matrix recording type in the table.
    /// </summary>
    /// <param name="MatrixRecordingType">The matrix recording type.</param>
    /// <param name="ItemDistrCreationType">The item distribution creation type.</param>
    procedure InsertDistributionType(MatrixRecordingType: Enum "Matrix Recording Type"; ItemDistrCreationType: Enum "Item Distr. Creation Type")
    var
        ItemDistrCreationTypeRec: Record "Item Distr. Creation Type";
    begin
        ItemDistrCreationTypeRec.Reset();
        ItemDistrCreationTypeRec.SetRange("Matrix Recording Type", MatrixRecordingType);

        if not ItemDistrCreationTypeRec.IsEmpty() then
            exit; // Record already exists

        Clear(ItemDistrCreationTypeRec);
        ItemDistrCreationTypeRec.Validate("Matrix Recording Type", MatrixRecordingType);
        ItemDistrCreationTypeRec.Validate("Item Distr. Creation Type", ItemDistrCreationType);
        ItemDistrCreationTypeRec.Insert(false);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitializeItemDistributionTypes()
    begin
    end;
}