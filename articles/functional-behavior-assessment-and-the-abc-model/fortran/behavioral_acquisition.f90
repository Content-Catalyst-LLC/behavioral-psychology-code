program behavioral_acquisition
  implicit none

  integer :: t
  real :: behavior_strength
  real, parameter :: reinforcement = 0.70
  real, parameter :: learning_rate = 0.10

  behavior_strength = 0.20

  print *, "Session", "BehaviorStrength"

  do t = 1, 40
     behavior_strength = behavior_strength + learning_rate * reinforcement * (1.0 - behavior_strength)
     if (behavior_strength > 1.0) behavior_strength = 1.0
     if (behavior_strength < 0.0) behavior_strength = 0.0
     print *, t, behavior_strength
  end do

end program behavioral_acquisition
