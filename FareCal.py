
Vehicles = {
    "economy" : 10,
    "premium" : 18,
    "suv" : 25
}

def calculate_fare(km,vehicle_type,hour):
    if vehicle_type not in Vehicles:
        print("\nService is not available\n")
        return
    base_fare = km * Vehicles[vehicle_type]
    if 17<= hour and hour <=20:
        final_fare = base_fare * 1.5
    else:
        final_fare = base_fare
    return final_fare

try:
    ride_distance = float(input("Enter distance(km): "))
    vehicle_type = input("Enter your prefered vehicle type (Economy/Premium/SUV): ").lower()
    ride_time = int(input("Enter your ride hour (0-23): "))

    if ride_time <=0 or ride_time > 23:
        print("Enter invalid ride hour")
    else:
        fare = calculate_fare(ride_distance,vehicle_type,ride_time)
        if fare is not None:
            print("Distance     :", ride_distance, "km")
            print("Vehicle Type :", vehicle_type)
            print("Ride Time    :", ride_time)
            print("Total Fare   :", fare,"inr")

except ValueError:
    print("Please Enter valid values")
