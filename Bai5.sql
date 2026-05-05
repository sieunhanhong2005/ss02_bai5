/*
	Kich ban 1 ( So du am ): 1 giao dich thanh toan duoc thuc hien khi so du trong vi ko du se dan den tai khoan bi am tien
    Kich ban 2 ( Vi ao ): 1 khach hang co tinh tao ra nhieu vi de tan dung nhieu chuong trinh khuyen mai ma cong ty dua ra cho vi moi
    Kich ban 3 ( giao dich ao ): Giao dich rut tien voi so tien am se khien vi tu dong tang len 
*/
CREATE TABLE Wallets (
	Wallet_id int primary key auto_increment,
    Customer_id int not null unique,
    Balance decimal(10,2) not null check(Balance >= 0)
);
CREATE TABLE Transactions(
	Transactions_id int primary key auto_increment,
    Wallet_id int not null,
    transaction_type varchar(50) not null,
    amout decimal(10,2) not null check(amout > 0),
    transaction_time datetime default current_timestamp,
    foreign key(Wallet_id) references Wallets(Wallet_id)
)