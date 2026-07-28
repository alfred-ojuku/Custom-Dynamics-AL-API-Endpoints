codeunit 50148 "SalesOrderAPI"
{
    procedure PostSalesOrder(SalesHeaderSystemId: Guid): Text
    var
        SalesHeader: Record "Sales Header";
        SalesPost: Codeunit "Sales-Post";
    begin
        if not SalesHeader.GetBySystemId(SalesHeaderSystemId) then
            Error('Sales order with SystemId %1 not found.', SalesHeaderSystemId);

        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            Error('Document %1 is not a sales order.', SalesHeader."No.");

        SalesHeader.Ship := true;
        SalesHeader.Invoice := true;
        SalesPost.Run(SalesHeader);

        exit('Sales order posted successfully.');
    end;
}
