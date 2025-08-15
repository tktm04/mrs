package mrs.domain.service.reservation;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.parameters.P;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import mrs.domain.model.ReservableRoom;
import mrs.domain.model.ReservableRoomId;
import mrs.domain.model.Reservation;
import mrs.domain.model.User;
import mrs.domain.repository.reservation.ReservationRepository;
import mrs.domain.repository.room.ReservableRoomRepository;

@Service
@Transactional
public class ReservationService {
    @Autowired
    ReservationRepository reservationRepository;
    @Autowired
    ReservableRoomRepository reservableRoomRepository;

    public Reservation reserve(Reservation reservation) {
        ReservableRoomId reservableRoomId = reservation.getReservableRoom().getReservableRoomId();
        System.out.println("=== 重複チェック開始 ===");
        System.out.println("検索するReservableRoomId: " + reservableRoomId);
        
        ReservableRoom reservable = reservableRoomRepository.findOneForUpdateByReservableRoomId(reservableRoomId);
        if (reservable == null) {
            throw new UnavailableReservationException("指定された会議室は予約できません。");
        }

        List<Reservation> existingReservations = reservationRepository.findByReservableRoom_ReservableRoomIdOrderByStartTimeAsc(reservableRoomId);
        System.out.println("既存予約数: " + existingReservations.size());
        
        for (Reservation existing : existingReservations) {
            System.out.println("既存予約: " + existing.getStartTime() + "-" + existing.getEndTime());
            System.out.println("重複チェック: " + existing.overlap(reservation));
        }
        
        boolean overlap = existingReservations.stream().anyMatch(x -> x.overlap(reservation));
        System.out.println("重複結果: " + overlap);
        
        if (overlap) {
            throw new AlreadyReservedException("指定された会議室は既に予約されています。");
        }

        reservationRepository.save(reservation);
        return reservation;
    }

    @PreAuthorize("hasRole('ADMIN') or #reservation.user.userId == #requestUser.userId")
    public void cancel(@P("reservation") Reservation reservation, @P("requestUser") User requestUser) {
        reservationRepository.delete(reservation);
    }

    public Reservation findOne(Integer reservationId) {
        Reservation reservation = reservationRepository.findById(reservationId).orElse(null);
        if (reservation == null) {
            throw new IllegalStateException("指定された予約はキャンセルできません。");
        }
        return reservation;
    }

    public List<Reservation> findReservations(ReservableRoomId reservableRoomId) {
        return reservationRepository.findByReservableRoom_ReservableRoomIdOrderByStartTimeAsc(reservableRoomId);
    }
}
