C
C This Fortran code is to convert precip rate(PRATE to 
C   accumulated precip (APCP) in the global master file
C   (grib2 fix files)
C  Program time: 11/11/2025, by  Binbin Zhou, Lynker
C
C  raw data
       use grib_mod
       real,allocatable,dimension(:) :: apcp_06h, prate_06h

       integer iyr,imon,idy,ihr
       character*50 gdss(400)
       integer IENS, GRIDID, kgdss(200), lengds,im,jm,km,jf
       character*40 filename, output
       integer iunit,ounit, jpdt(100),idsect(100)
       type(gribfield) :: gfld
       character*2 cyc 
       character*3 fhr
       character*8 mdl 
       integer ifhr

       GRIDID=255
       read(*,*) cyc, fhr 
       write(*,*) 'cyc=',cyc,' fhr=', fhr
       if(GRIDID.eq.255) then   !For GFS master file
         im=3072
         jm=1536
         jf=im*jm
       else
         call makgds(GRIDID, kgdss, gdss, lengds, ier)
         im=kgdss(2)
         jm=kgdss(3)
         jf=kgdss(2)*kgdss(3)
       end if

       write(*,*) 'jf=',jf

       allocate(apcp_06h(jf))
       allocate(prate_06h(jf))

        jpdt=-1
        idsect=-1

       !do 1000 i=1,nfhr    !fhr(i):00 03 06 09, ....or 00 01 02 03 04 .... 
        filename='gfs.t'//cyc//'z.prate_master.f'//fhr//'.grib2'
        output='gfs.t'//cyc//'z.apcp_master.f'//fhr//'.grib2'
        write(*,*) 'filename=',filename
        write(*,*) 'output=',output

        iunit=10
        call baopenr(iunit,filename ,ierr)
        write(*,*) 'open ', filename, 'ierr=',ierr

ccc  Read PRATE
 
        jpdtn=8 
        jpd1=1
        jpd2=7
        jpd10=1
        jpd12=0

        call readGB2(iunit,jpdtn,jpd1,jpd2,1,0,gfld,iret)
        if (iret.eq.0) then
         prate_06h(:)=gfld%fld(:)
         jpdt(:)=gfld%ipdtmpl(:)
         idsect(:)=gfld%idsect(:)
         apcp_06h(:)=prate_06h(:)*3600.0*6.0
        else
         write(*,*)'read file error: ',filename, 'iret=',iret 
        end if

c        do k=1,30
c         write(*,'(i10,6i5)')k,idsect(k),idsect(k),idsect(k),
c     +        jpdt(k), jpdt(k), jpdt(k)
c        end do


        call baclose(iunit,ierr)

ccc write APCP out 

        iunit12=20
        call baopen(iunit12,output,ierr)
        if (ierr.ne.0) then
           write(*,*) 'open file error', output
        end if
 
        gfld%fld(:)=apcp_06h(:)

        gfld%ipdtmpl(2)=8

        call putgb2(iunit12,gfld,iret)
        if (iret .ne. 0) then
         write (*,*) iret, ' putgb2  error'
        end if

        call baclose(iunit12,ierr)

      stop
      end


      subroutine readGB2(igrb2,jpdtn,jpd1,jpd2,jpd10,jpd12,
     +                   gfld,iret)

        use grib_mod

        type(gribfield) :: gfld 
 
        integer jids(200), jpdt(200), jgdt(200)
        integer jpd1,jpd2,jpdtn
        logical :: unpck=.true. 

c        write(*,*) 'jpdtn,jpd1,jpd2,jpd10,jpd12=',
c     +     jpdtn,jpd1,jpd2,jpd10,jpd12

        jids=-9999  !array define center, master/local table, year,month,day, hour, etc, -9999 wildcard to accept any
        jpdt=-9999  !array define Product, to be determined
        jgdt=-9999  !array define Grid , -9999 wildcard to accept any


        jdisc=-1    !discipline#  -1 wildcard 
        jgdtn=-1    !grid template number,    -1 wildcard
        jskp=0      !Number of fields to be skip, 0 search from beginning
        ifile=0

        jpdt(1)=jpd1   !Category #     
        jpdt(2)=jpd2   !Product # under this category     
        jpdt(10)=jpd10
        if(jpd10.eq.100) then
           jpdt(12)=jpd12*100   !pressure level     
        else
           jpdt(12)=jpd12
        end if

        write(*,*) 'checking:',jpdtn, jpdt(1),jpdt(2),jpdt(10),jpdt(12)
         call getgb2(igrb2,ifile,jskp,jdisc,jids,jpdtn,jpdt,jgdtn,jgdt,
     +        unpck, jskp1, gfld,iret)

        return
        end 
         
