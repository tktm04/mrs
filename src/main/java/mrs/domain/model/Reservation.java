package mrs.domain.model;

import java.io.Serializable;
import java.time.LocalTime;
import java.util.Objects;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinColumns;

@Entity
public class Reservation implements Serializable {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer reservationId;

    private LocalTime startTime;

    private LocalTime endTime;

    @ManyToOne
    @JoinColumns({
        @JoinColumn(name = "reserved_date", referencedColumnName = "reserved_date"),
        @JoinColumn(name = "room_id", referencedColumnName = "room_id")
    })
    private ReservableRoom reservableRoom;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    public boolean overlap(Reservation target) {
        System.out.println("=== overlapチェック ===");
        System.out.println("this.reservableRoom: " + this.reservableRoom);
        System.out.println("target.reservableRoom: " + target.reservableRoom);
        System.out.println("this.startTime: " + this.startTime);
        System.out.println("target.startTime: " + target.startTime);
        System.out.println("this.endTime: " + this.endTime);
        System.out.println("target.endTime: " + target.endTime);
        
        if (!Objects.equals(reservableRoom.getReservableRoomId(), target.reservableRoom.getReservableRoomId())) {
            System.out.println("ReservableRoomIdが異なるため重複なし");
            return false;
        }
        if (startTime.equals(target.startTime) && endTime.equals(target.endTime)) {
            System.out.println("完全一致のため重複あり");
            return true;
        }
        boolean overlap = target.endTime.isAfter(startTime) && endTime.isAfter(target.startTime);
        System.out.println("時間的重複チェック結果: " + overlap);
        return overlap;
    }

    // Getters and Setters 
    public Integer getReservationId() {
        return reservationId;
    }

    public void setReservationId(Integer reservationId) {
        this.reservationId = reservationId;
    }

    public LocalTime getStartTime() {
        return startTime;
    }

    public void setStartTime(LocalTime startTime) {
        this.startTime = startTime;
    }

    public LocalTime getEndTime() {
        return endTime;
    }

    public void setEndTime(LocalTime endTime) {
        this.endTime = endTime;
    }

    public ReservableRoom getReservableRoom() {
        return reservableRoom;
    }

    public void setReservableRoom(ReservableRoom reservableRoom) {
        this.reservableRoom = reservableRoom;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

}
