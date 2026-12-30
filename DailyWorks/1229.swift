import Playgrounds

#Playground {
    struct ReceiptItem {
        let name: String
        let quantity: Int
        let price: Int
    }
    
    enum ReceiptError: Error {
        case wrongFieldCount(Int)
        case invalidNumber(String)
    }
    
    func parseLine(_ line: String) throws -> ReceiptItem {
        let split = line.split(separator: ",")
        guard split.count == 3 else {
            throw ReceiptError.wrongFieldCount(split.count)
        }
        
        let name = String(split[0])
        let quantity = String(split[1])
        let price = String(split[2])
        
        guard let quantityInt = Int(quantity) else { throw ReceiptError.invalidNumber(quantity) }
        guard let priceInt = Int(price) else { throw ReceiptError.invalidNumber(price) }
        
        
        let item = ReceiptItem(name: name, quantity: quantityInt, price: priceInt)
        return item
    }
    
    let line1 = "りんご,19,0"
    do {
        let item = try parseLine(line1)
        print(item.name)
        print(item.quantity)
        print(item.price)
    } catch ReceiptError.wrongFieldCount(let count) {
        print("Lineが\(count)個でした")
    } catch ReceiptError.invalidNumber(let quantity) {
        print("\(quantity)のところを整数にしてください。")
    }
}
