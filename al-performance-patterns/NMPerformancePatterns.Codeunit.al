codeunit 50300 "NM Performance Patterns"
{
    // Load only the fields the loop actually reads.
    // For a simple count, SetRange(Blocked, true) + Count() is faster; this shows SetLoadFields before a read loop.
    procedure GetBlockedItemCount(): Integer
    var
        Item: Record Item;
        BlockedCount: Integer;
    begin
        Item.SetLoadFields(Blocked);
        if Item.FindSet() then
            repeat
                if Item.Blocked then
                    BlockedCount += 1;
            until Item.Next() = 0;
        exit(BlockedCount);
    end;

    // Check whether at least one matching row exists without loading a full record or counting every row.
    procedure EnsureSalesOrderHasLines(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
        NoLinesErr: Label 'Sales %1 %2 has no lines.', Comment = '%1 = Document Type, %2 = Document No.';
    begin
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.IsEmpty() then
            Error(NoLinesErr, SalesHeader."Document Type", SalesHeader."No.");
    end;

    // Sum a normal decimal field in SQL instead of looping through ledger entries.
    procedure GetCustomerAmountAsOfDate(CustomerNo: Code[20]; AsOfDate: Date): Decimal
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        DetailedCustLedgEntry.SetRange("Customer No.", CustomerNo);
        DetailedCustLedgEntry.SetRange("Posting Date", 0D, AsOfDate);
        DetailedCustLedgEntry.CalcSums("Amount (LCY)");
        exit(DetailedCustLedgEntry."Amount (LCY)");
    end;

    // Calculate a FlowField up front with SetAutoCalcFields instead of calling CalcFields inside the loop.
    procedure GetTotalBalanceForPostingGroup(CustomerPostingGroup: Code[20]): Decimal
    var
        Customer: Record Customer;
        TotalBalance: Decimal;
    begin
        Customer.SetRange("Customer Posting Group", CustomerPostingGroup);
        Customer.SetLoadFields("Customer Posting Group");
        Customer.SetAutoCalcFields("Balance (LCY)");
        if Customer.FindSet() then
            repeat
                TotalBalance += Customer."Balance (LCY)";
            until Customer.Next() = 0;
        exit(TotalBalance);
    end;

    // Update one field across matching rows in a single statement when per-record triggers are not needed.
    procedure UpdateShippingAgentOnSalesLines(SalesHeader: Record "Sales Header"; NewAgentCode: Code[10])
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.ModifyAll("Shipping Agent Code", NewAgentCode);
    end;
}
