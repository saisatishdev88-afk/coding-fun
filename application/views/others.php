<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->visa_others_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Others</h3>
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
                        <li class="breadcrumb-item"><a href="#">Visa</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Others</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-5 cmscontent">
        <?php
        $i = 0;
        foreach ($others as $row) {
            $i++;
            if ($i % 2 == 1) {
                ?>
                <div class="row justify-content-around pb-5">
                    <div class="col-lg-5 col-md-6 align-self-center order-lg-0 order-md-0 order-1">
                        <h3><?= $row->title ?></h3>
                        <?= $row->description ?>
                        <a href="#getinModal" data-bs-toggle="modal" class="btn-get-in-touch"><i class="fal fa-globe"></i> Get in touch</a>
                    </div>
                    <div class="col-lg-7 col-md-6 col-8 order-lg-1 order-md-1 order-0">
                        <img src="<?= base_url() ?>uploads/<?= $row->image ?>" alt="" class="img-fluid img-thumbnail shadow-sm">
                    </div>
                </div>
                <?php
            }
            ?>

            <?php
            if ($i % 2 == 0) {
                ?>

                <div class="row justify-content-around pb-5">
                    <div class="col-lg-7 col-md-6 col-8">
                        <img src="<?= base_url() ?>uploads/<?= $row->image ?>" alt="" class="img-fluid img-thumbnail shadow-sm">
                    </div>
                    <div class="col-lg-5 col-md-6 align-self-center">
                        <h3><?= $row->title ?></h3>
                        <?= $row->description ?>
                        <a href="#getinModal" data-bs-toggle="modal" class="btn-get-in-touch"><i class="fal fa-globe"></i> Get in touch</a>
                    </div>
                </div>
                <?php
            }
        }
        ?>
    </div>
</div>
