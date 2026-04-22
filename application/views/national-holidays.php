<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $national_img->background_img ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3><?= $national_holiday_name ?></h3>
            </div>
        </div>
    </div>
</div>
<div class="breadbg">
    <div class="cust-container">
        <div class="row">
            <div class="col-lg-12 col-md-12">
                <nav aria-label="breadcrumb position-relative">
                    <ul class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="#">National Holidays</a></li>
                        <li class="breadcrumb-item active" aria-current="page"><?= $holiday_name ?></li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="row pt-3 pb-5">
        <!--        <div align="center">
                    <button class="filter-button" data-filter="all">All</button>
                    <button class="filter-button" data-filter="national">National</button>
                                <button class="filter-button" data-filter="international">International</button>
                </div>-->
        <br/>
        <?php
        foreach ($holidays as $row) {

            $this->db->where('id', $row->location_id);
            $city_id = $this->db->get('manage_cities')->row()->zone_id;
            $this->db->where('id', $city_id);
            $type = $this->db->get('destinations')->row()->type;
            ?>

            <div class="col-lg-4 col-md-6 col-sm-6 filter <?= $type == 'National' ? 'national' : 'international' ?>">
                <div class="gallery_product">
                    <a href="<?= base_url() ?>tour_package_view/"><img src="<?= base_url() ?>uploads/<?= $row->image ?>" style="background-size: contain; background-position:center center" class="img-fluid"></a>
                    <div class="trpcatg"><?= $row->type ?></div>
                    <div class="trpkgbox">
                        <h3><a href="<?= base_url() ?>tour_package_view/<?= $row->slug ?>"><?= $row->title ?></a></h3>
                        <p><?= $row->slot ?></p>
                    </div>
                </div>
            </div>

        <?php } ?>

    </div>
</div>
