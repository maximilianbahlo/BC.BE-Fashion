/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232554 "BET FN Customer Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Supplier Condition" = rd,
                      tabledata "Contact" = rm,
                      tabledata "Customer" = r;

    /// <summary>
    /// Check if deletion is allowed (Customer hierarchy).
    /// </summary>
    /// <param name="Customer_PT">the customer that will be checked.</param>
    procedure CheckIfDeletionIsAllowed(var Customer_PT: Record Customer)
    var
        Customer_LT: Record Customer;
        CannotDeleteBecauseOutstandingSalesErr: Label 'You cannot delete %1 %2 because there is at least one outstanding Sales %3 for this customer.', Comment = '%1 %2 %3';
    begin
        // Übernommen aus TAB18 OnDelete().
        // Check Customer hierarchy
        Customer_LT.Reset();
        Customer_LT.SetCurrentKey("BET FN Head Establishment No", "BET FN Organization Unit No");
        Customer_LT.SetRange("BET FN Head Establishment No", Customer_PT."No.");
        Customer_LT.SetFilter("No.", '<>%1', Customer_PT."No.");
        if not Customer_LT.IsEmpty() then
            Error(CannotDeleteBecauseOutstandingSalesErr, Customer_PT.TableCaption(), Customer_PT."No.", Customer_PT.FieldCaption(Customer_PT."BET FN Head Establishment No"));

        Customer_LT.Reset();
        Customer_LT.SetCurrentKey("BET FN Head Establishment No", "BET FN Organization Unit No");
        Customer_LT.SetRange("BET FN Organization Unit No", Customer_PT."No.");
        Customer_LT.SetFilter("No.", '<>%1', Customer_PT."No.");
        if not Customer_LT.IsEmpty() then
            Error(CannotDeleteBecauseOutstandingSalesErr, Customer_PT.TableCaption(), Customer_PT."No.", Customer_PT.FieldCaption(Customer_PT."BET FN Organization Unit No"));

        Customer_LT.Reset();
        Customer_LT.SetRange("Bill-to Customer No.", Customer_PT."No.");
        Customer_LT.SetFilter("No.", '<>%1', Customer_PT."No.");
        if not Customer_LT.IsEmpty() then
            Error(CannotDeleteBecauseOutstandingSalesErr, Customer_PT.TableCaption(), Customer_PT."No.", Customer_PT.FieldCaption(Customer_PT."Bill-to Customer No."));

    end;

    /// <summary>
    /// Reset "Customer No." on linked contacts.
    /// </summary>
    /// <param name="Customer_PT">source customer</param>
    procedure DeleteCustomerNoOnContacts(var Customer_PT: Record Customer)
    var
        Contact_LT: Record Contact;
    begin
        Contact_LT.SetCurrentKey("BET FN Customer Number");
        Contact_LT.SetRange("BET FN Customer Number", Customer_PT."No.");
        Contact_LT.ModifyAll("BET FN Customer Number", '');
    end;

    /// <summary>
    /// Delete supplier conditions for customer.
    /// </summary>
    /// <param name="Customer_PT">source customer</param>
    procedure DeleteSupplierConditions(var Customer_PT: Record Customer)
    var
        SupplierCondition_LT: Record "BET FN Supplier Condition";
    begin
        SupplierCondition_LT.Reset();
        SupplierCondition_LT.SetRange(Type, SupplierCondition_LT.Type::Customer);
        SupplierCondition_LT.SetRange("Source No.", Customer_PT."No.");
        SupplierCondition_LT.DeleteAll(true);
    end;

    /// <summary>
    /// Check whether customer is set up for shadow postings.
    /// </summary>
    /// <param name="Customer">source customer</param>
    /// <param name="xCustomer">source customer before modification</param>
    procedure CheckTransferAndShadowCustomer(var Customer: Record Customer; var xCustomer: Record Customer);
    var
        LocationErr: Label 'The value of the field "%1" of record "%2" must be false.', Comment = '%1 = Fieldcaption, %2 = RecordId';
    begin
        // [shadow-stock]
        if Customer."BET FN Transfer Customer" then
            if Customer."BET FN Shadow Loc Customer" then
                Error(LocationErr, Customer.FieldCaption("BET FN Shadow Loc Customer"), Customer.RecordId());

        if Customer."BET FN Shadow Loc Customer" then
            if Customer."BET FN Transfer Customer" then
                Error(LocationErr, Customer.FieldCaption("BET FN Transfer Customer"), Customer.RecordId());
    end;

    /// <summary>
    /// Resets the values for shadow postings for customer.
    /// </summary>
    /// <param name="Customer">source customer</param>
    /// <param name="xCustomer">source customer before modification</param>
    /// <param name="CurrFieldNo_P">current field no.</param>
    procedure OnAfterValidateShadowLocationCustomer(var Customer: Record Customer; var xCustomer: Record Customer; CurrFieldNo_P: Integer);
    begin
        // [shadow-stock]
        if Customer."BET FN Shadow Loc Customer" then begin
            Customer."BET FN Transfer Customer" := false;
            Customer."BET FN Transfer Cust Loc Code" := '';
            Customer."BET FN Shadow Location Code" := '';
        end;
    end;

    /// <summary>
    /// Resets the values for shadow postings for customer.
    /// </summary>
    /// <param name="Customer">source customer</param>
    /// <param name="xCustomer">source customer before modification</param>
    /// <param name="CurrFieldNo">current field no.</param>
    procedure OnAfterValidateTransferCustomer(var Customer: Record Customer; var xCustomer: Record Customer; CurrFieldNo: Integer);
    begin
        // [shadow-stock]
        if Customer."BET FN Transfer Customer" then begin
            Customer."BET FN Shadow Loc Customer" := false;
            Customer."BET FN Shadow Location Code" := '';
            Customer."BET FN Transfer Cust Loc Code" := '';
        end;
    end;
}